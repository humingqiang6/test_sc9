<template>
  <div>
    <h1>Datos Cargados</h1>
    <div v-if="cargando">Cargando...</div>
    <div v-else>
      <ul>
        <li v-for="item in datos" :key="item.id">
          {{ item.nombre }} - {{ item.descripcion }}
        </li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'ComponenteVueDatos',
  data() {
    return {
      datos: [],
      cargando: true
    }
  },
  async created() {
    // Simulación de carga de datos en el gancho created
    try {
      // Simulamos una llamada a una API
      await this.cargarDatos();
    } catch (error) {
      console.error('Error al cargar los datos:', error);
    } finally {
      this.cargando = false;
    }
  },
  methods: {
    async cargarDatos() {
      // Simulamos una petición asíncrona con datos de ejemplo
      return new Promise((resolve) => {
        setTimeout(() => {
          this.datos = [
            { id: 1, nombre: 'Elemento 1', descripcion: 'Descripción del elemento 1' },
            { id: 2, nombre: 'Elemento 2', descripcion: 'Descripción del elemento 2' },
            { id: 3, nombre: 'Elemento 3', descripcion: 'Descripción del elemento 3' }
          ];
          resolve();
        }, 1000);
      });
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}
h1 {
  color: #42b983;
}
ul {
  list-style-type: none;
  padding: 0;
}
li {
  background: #f9f9f9;
  margin: 5px 0;
  padding: 10px;
  border-radius: 4px;
}
</style>