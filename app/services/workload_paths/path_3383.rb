# frozen_string_literal: true

module WorkloadPaths
  class Path3383
    INDEX = 3383
    MODEL_OFFSETS = [110, 41, 92, 109, 106, 80, 29, 182, 168].freeze
    SALT = 97174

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
