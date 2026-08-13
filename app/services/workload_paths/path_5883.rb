# frozen_string_literal: true

module WorkloadPaths
  class Path5883
    INDEX = 5883
    MODEL_OFFSETS = [183, 32, 82, 120, 96, 109, 153, 181].freeze
    SALT = 37286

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
