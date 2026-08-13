# frozen_string_literal: true

module WorkloadPaths
  class Path5253
    INDEX = 5253
    MODEL_OFFSETS = [66, 36, 38, 52].freeze
    SALT = 61425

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
