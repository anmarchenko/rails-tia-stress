# frozen_string_literal: true

module WorkloadPaths
  class Path5541
    INDEX = 5541
    MODEL_OFFSETS = [132, 157, 10, 92, 17, 56, 155, 140].freeze
    SALT = 11868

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
