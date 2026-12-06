async function fetchWebApi(url) { 
  try {
    const response = await fetch(url);
  
    if (!response.ok) {
      throw new Error(`HTTP error: ${ response.status }`);
    }
    const data = await response.json();
    
    return data;
  } catch (error) {
    console.error("Failed to fetch data: ", error);
  }
}

function updateScripterHeader(ext, title) {
  const div = document.getElementById("scripter-title");
  full_title = (ext == null) ? title : ext.concat(' ', title);
  div.innerHTML = full_title;
}

function updateScripterSceneNumber(number) {
  const div = document.getElementById("scripter-number");
  div.innerHTML = number;
}

function updateScripterDisplay(text) {
  const div = document.getElementById("scripter-display");
  div.innerHTML = text;
}

function updateScripterControls(index, count) {
  document.getElementById("first-scene").disabled = (index <= 1) ? true : false;
  document.getElementById("prev-ten-scene").disabled = ((index < 11) || (count < 10)) ? true : false;
  document.getElementById("prev-scene").disabled = (index == 0) ? true : false;
  document.getElementById("next-scene").disabled = (index == count) ? true : false;
  document.getElementById("next-ten-scene").disabled = (index <= (count - 10)) ? false : true;
  document.getElementById("last-scene").disabled = (index == count) ? true : false;
}

function updateSceneNumber(number, id) {
  const indexDiv = getCurrentScripterDiv();
  indexDiv.dataset.number = number;
  indexDiv.dataset.id = id;
}

function createSpan(text, style) {
    const span = document.createElement("span");
    if (style != null) {
      span.className = style.concat("-colour");
    }
    if (text == "<br />") {
      const br = document.createElement("br");
      span.appendChild(br);
      return span;
    }
    const spanText = document.createTextNode(text);
    span.appendChild(spanText);

    return span;
}

function formatSceneText(sceneEvent, style) {
  const sceneTextPara = document.createElement("p");

    if (sceneEvent.scene_event_type == "character_text") {
    const characterText = `${sceneEvent.character }: `;

    const characterSpan = createSpan(characterText, style);
    const textSpan = createSpan(sceneEvent.text, null);
    
    sceneTextPara.appendChild(characterSpan);
    sceneTextPara.appendChild(textSpan);

    return sceneTextPara;
  }

  if (sceneEvent.scene_event_type == "scene_text") {
    const sceneTextSpan = createSpan(sceneEvent.text, style);
    sceneTextPara.appendChild(sceneTextSpan);
    
    return sceneTextPara;
  }
  if (sceneEvent.scene_event_type == "intro_text") {
    const introStyle = `scripter-intro ${ style }`
    const sceneTextSpan = createSpan(sceneEvent.text, introStyle);
    sceneTextPara.appendChild(sceneTextSpan);
    
    return sceneTextPara;
  }
}

function updateScripterText(scene, scripterDiv, style) {
  scene.scene_events.forEach((sceneEvent) => {
    const sceneTextPara = formatSceneText(sceneEvent, style);
    scripterDiv.appendChild(sceneTextPara);
  });
}

async function changeScene(type, data, command) {
  const indexDiv = getCurrentScripterDiv();
  
  const number = indexDiv.dataset.number;
  const id = indexDiv.dataset.id;
  const style = indexDiv.dataset.style;

  if (type == "index") {
    const scene = await getIndexScene(id, command);
    return updateScene(scene, style);
  }
  if (type == "film") {
    const scene = await getSceneByFilm(data, number, id, command); 
    return updateScene(scene, style);
  }
  const selectedCharacter = getSelectedCharacter();
  const film = getSelectedFilm();

  const scene = await getSceneByCharacter(data, id, command, film, selectedCharacter);
  return updateScene(scene, style);
}

async function getSceneByCharacter(character, id, command, film, selectedCharacter) {
  const url = `/scripter/character-scene?character=${ character }&film=${ film }&selectedcharacter=${ selectedCharacter }&id=${ id }&command=${ command }`;
  return await fetchWebApi(url);
}

async function getSceneByFilm(film, index, id, command) {
  const url = `/scripter/film-scene?film=${ film }&index=${ index }&id=${ id }&command=${ command }`;
  return await fetchWebApi(url);
}

async function getIndexScene(index, command) {
  const url = `/scripter/intro-scene?id=${ index }&command=${ command }`;
  return await fetchWebApi(url);
}

function updateScene(scene, style) {
  const scripterDiv = document.getElementById("scripter-scene-events");
  scripterDiv.innerHTML = "";
  scripterDiv.scrollTop = 0;

  updateScripterText(scene, scripterDiv, style);
  updateSceneNumber(scene.number, scene.id);
  updateScripterHeader(scene.ext, scene.title);
  updateScripterSceneNumber(scene.number);
  updateScripterDisplay(scene.display);
  updateScripterControls(scene.scene_index, scene.scene_count);
}

function getCurrentScripterDiv() {
  return document.getElementById("scripter");
}

function getSelectedFilm() {
  return document.querySelector('input[name="film-radios"]:checked').value;
}

function getSelectedCharacter() {
  return document.querySelector('input[name="character-radios"]:checked').value;
}

async function changeCharacter(characterRadios) {
  const film = getSelectedFilm();
  const selectedCharacter = characterRadios.value;
  
  const scripterDiv = getCurrentScripterDiv();
  
  const style = scripterDiv.dataset.style;
  const character = scripterDiv.dataset.data;

  const scene = await getSceneByCharacter(character, 0, "first", film, selectedCharacter);
  
  console.log(scene);
  return updateScene(scene, style);
}

async function getCharactersByFilmAndCharacter(film_code, character_slug) {
  const url = `/scripter/characters-by-film-and-character?film=${ film_code }&character=${ character_slug }`;
  const data = await fetchWebApi(url);
  return data;
}

function updateCharacterRadios(film, data, selectedCharacter) {
  const radioToolbar = document.getElementById("character-radio-toolbar");
  radioToolbar.innerHTML = "";

  data.unshift({ "slug": "all", "name": "all" });

  data.forEach((character, index) => {
    const radio = document.createElement("input");
    radio.type = "radio";
    radio.name = "character-radios";
    radio.value = character.slug;
    radio.id = `character-radio-${ (index + 1) }`;
    radio.autocomplete = "off";
    radio.onchange = function() { changeCharacter(this); };
    radio.checked = (selectedCharacter == character.slug);

    const label = document.createElement("label");
    label.htmlFor = radio.id;
    label.textContent = character.name;
    label.className = `${ film }-radio`;

    radioToolbar.append(radio, label);
  });
}

function setSelectedCharacter(selected_character, characters) {
  const found_character = characters.find(character => character.slug === selected_character);

  if (found_character == null) {
    return "all";
  }
  return selected_character;
}

async function changeSelectedFilm(filmRadios) {
  const film = filmRadios.value;
  
  const scripterDiv = getCurrentScripterDiv();
  
  const character = scripterDiv.dataset.data;
  const style = scripterDiv.dataset.style;

  const characters = await getCharactersByFilmAndCharacter(film, character);
  let selectedCharacter = getSelectedCharacter(); 
  selectedCharacter = setSelectedCharacter(selectedCharacter, characters);
 
  updateCharacterRadios(film, characters, selectedCharacter);

  const scene = await getSceneByCharacter(character, 0, "first", film, selectedCharacter);
  
  console.log(scene);
  return updateScene(scene, style);
}