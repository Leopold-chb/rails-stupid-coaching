class QuestionsController < ApplicationController
  def ask
  end

  def answer
    @question = params[:question] || ""
    @answer = coach_answer(@question)
  end

  private

  def coach_answer(question)
    return random_hard_response("empty") if question.blank?

    question_lower = question.downcase.strip

    if question_lower.match?(/\b(going|go|going to|will go|am going)\s+(to\s+)?(work|office|job)\b/i) ||
       question_lower == "i am going to work" ||
       question_lower == "i'm going to work"
      return random_hard_response("positive")
    end

    if question.end_with?("?")
      return random_hard_response("question")
    end

    if question_lower.match?(/\b(tired|sleepy|exhausted|can't|cannot)\b/i)
      return random_hard_response("tired")
    end

    if question_lower.match?(/\b(why|what|how|when|where|who)\b/i)
      return random_hard_response("question")
    end

    if question_lower.match?(/\b(help|help me|please|need)\b/i)
      return random_hard_response("help")
    end

    random_hard_response("default")
  end

  def random_hard_response(type)
    responses = {
      "empty" => [
        "Stop wasting my time! Get dressed and go to work NOW!",
        "Are you serious? That's not even a question! GO TO WORK!",
        "Empty question? That's exactly why you need to work harder! GET MOVING!",
        "No question? No excuses! Get your butt to work immediately!"
      ],
      "positive" => [
        "Finally! Now stop talking about it and actually DO IT!",
        "Good! But don't just say it, PROVE IT by going right now!",
        "About time! Now stop procrastinating and GET OUT OF HERE!",
        "Great! But actions speak louder than words - GO NOW!"
      ],
      "question" => [
        "Stop asking stupid questions! The only question you should ask is: 'When am I going to work?' Answer: NOW!",
        "Questions? Questions are for people who have time to waste! You should be working RIGHT NOW!",
        "Stop overthinking! Get dressed and go to work - that's the only answer you need!",
        "Too many questions, not enough action! Drop everything and GO TO WORK!",
        "Questions won't pay your bills! Work will! GET MOVING!",
        "Stop asking 'why' and start doing! GO TO WORK NOW!"
      ],
      "tired" => [
        "Tired? You think I care? Everyone's tired! Get up, get dressed, and GO TO WORK!",
        "Tired? That's not an excuse! Coffee exists for a reason. Now GET TO WORK!",
        "Tired? Welcome to life! Now stop complaining and GO TO WORK!",
        "Tired? You'll be even more tired if you don't work! GET MOVING!"
      ],
      "help" => [
        "Help? I'll help you: GET DRESSED AND GO TO WORK! That's all the help you need!",
        "You want help? Here's help: Stop asking for help and START WORKING!",
        "Help yourself by going to work! That's the best help you'll ever get!",
        "The only help you need is to get your butt to work RIGHT NOW!"
      ],
      "default" => [
        "I don't care what you said! Get dressed and go to work!",
        "Stop talking and start working! GO TO WORK NOW!",
        "Enough excuses! Get dressed and go to work immediately!",
        "Blah blah blah... The only thing I want to hear is: 'I'm going to work!' GO NOW!",
        "Stop wasting time! Get dressed and go to work RIGHT THIS INSTANT!",
        "I don't care about your problems! Get dressed and go to work!",
        "Less talk, more action! GO TO WORK NOW!",
        "Your excuses are boring me! Get dressed and go to work!"
      ]
    }

    responses[type].sample
  end
end
