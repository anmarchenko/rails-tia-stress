# frozen_string_literal: true

module WorkloadPaths
  class Path3461
    INDEX = 3461
    MODEL_OFFSETS = [110, 151, 159, 60, 177].freeze
    SALT = 21182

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
