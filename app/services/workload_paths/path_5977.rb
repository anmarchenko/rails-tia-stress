# frozen_string_literal: true

module WorkloadPaths
  class Path5977
    INDEX = 5977
    MODEL_OFFSETS = [34, 197, 135, 176, 64, 180, 86, 35, 41, 83, 199].freeze
    SALT = 91073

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
