# frozen_string_literal: true

module WorkloadPaths
  class Path6448
    INDEX = 6448
    MODEL_OFFSETS = [22, 72, 27, 144, 107, 47, 127, 92, 67, 175, 70, 155].freeze
    SALT = 97385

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
