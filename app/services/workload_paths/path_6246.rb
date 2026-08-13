# frozen_string_literal: true

module WorkloadPaths
  class Path6246
    INDEX = 6246
    MODEL_OFFSETS = [9, 64, 45, 168, 123, 69, 155].freeze
    SALT = 37522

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
