fetch("https://jsonplaceholder.typicode.com/users")
  .then((response) => response.json())
  .then((users) => console.log(users))
  .catch((error) => console.log(error))
  .finally(() => console.log('Finally triggered'))

// fetch json, kemudian masukin ke html (segaris)
// apa aja syntax javascript yang asynchronus? (PR)