using Microsoft.AspNetCore.Mvc;
using UserManagementAPI.Models;
using UserManagementAPI.Data;

namespace UserManagementAPI.Controllers
{
    [ApiController]
    [Route("[controller]")]
    public class UsersController : ControllerBase
    {
        [HttpGet]
        public IActionResult GetAll() => Ok(UserRepository.GetAll());

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            var user = UserRepository.GetById(id);
            if (user == null) return NotFound(new { error = "User not found" });
            return Ok(user);
        }

        [HttpPost]
        public IActionResult Create([FromBody] User user)
        {
            if (!ModelState.IsValid) return BadRequest(ModelState);
            var createdUser = UserRepository.Add(user);
            return CreatedAtAction(nameof(GetById), new { id = createdUser.Id }, createdUser);
        }

        [HttpPut("{id}")]
        public IActionResult Update(int id, [FromBody] User user)
        {
            if (!ModelState.IsValid) return BadRequest(ModelState);
            var existingUser = UserRepository.GetById(id);
            if (existingUser == null) return NotFound(new { error = "User not found" });

            user.Id = id;
            UserRepository.Update(user);
            return NoContent();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var existingUser = UserRepository.GetById(id);
            if (existingUser == null) return NotFound(new { error = "User not found" });

            UserRepository.Delete(id);
            return NoContent();
        }
    }
}

