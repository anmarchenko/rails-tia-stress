# frozen_string_literal: true

module WorkloadPaths
  class Path4393
    INDEX = 4393
    MODEL_OFFSETS = [198, 144, 59, 84, 91, 18, 177, 76, 192, 127, 57].freeze
    SALT = 30254

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
