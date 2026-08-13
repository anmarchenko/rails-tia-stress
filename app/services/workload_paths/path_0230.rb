# frozen_string_literal: true

module WorkloadPaths
  class Path0230
    INDEX = 230
    MODEL_OFFSETS = [124, 70, 50, 150, 44, 29, 136].freeze
    SALT = 11561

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
