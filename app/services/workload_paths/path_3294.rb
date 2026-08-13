# frozen_string_literal: true

module WorkloadPaths
  class Path3294
    INDEX = 3294
    MODEL_OFFSETS = [93, 11, 159, 104, 157, 72, 111, 124, 115, 170].freeze
    SALT = 91420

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
