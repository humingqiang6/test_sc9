import React from 'react';

const CustomGreeting = ({ name, greeting = "Hello", style = {} }) => {
  return (
    <div style={style}>
      {greeting}, {name}!
    </div>
  );
};

export default CustomGreeting;