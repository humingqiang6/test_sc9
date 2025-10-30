using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Threading.Tasks;

namespace WebApplication.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleDataController : ControllerBase
    {
        // GET: api/SampleData
        [HttpGet]
        public async Task<ActionResult<IEnumerable<string>>> Get()
        {
            var data = new List<string> { "value1", "value2", "value3" };
            return await Task.FromResult(data);
        }

        // GET: api/SampleData/5
        [HttpGet("{id}")]
        public async Task<ActionResult<string>> Get(int id)
        {
            if (id < 0)
            {
                return BadRequest("Invalid ID");
            }

            var data = $"value{id}";
            return await Task.FromResult(data);
        }

        // POST: api/SampleData
        [HttpPost]
        public async Task<ActionResult<string>> Post([FromBody] string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }

            // Process the value here
            var result = $"Received: {value}";
            return await Task.FromResult(result);
        }

        // PUT: api/SampleData/5
        [HttpPut("{id}")]
        public async Task<IActionResult> Put(int id, [FromBody] string value)
        {
            if (id < 0 || string.IsNullOrEmpty(value))
            {
                return BadRequest("Invalid parameters");
            }

            // Update the value here
            return await Task.FromResult(Ok($"Updated ID {id} with value: {value}"));
        }

        // DELETE: api/SampleData/5
        [HttpDelete("{id}")]
        public async Task<IActionResult> Delete(int id)
        {
            if (id < 0)
            {
                return BadRequest("Invalid ID");
            }

            // Delete the value here
            return await Task.FromResult(Ok($"Deleted ID: {id}"));
        }
    }
}