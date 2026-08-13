# frozen_string_literal: true

module WorkloadPaths
  class Path3173
    INDEX = 3173
    MODEL_OFFSETS = [113, 34, 52, 39, 127, 172, 2, 191, 182, 153, 137].freeze
    SALT = 95421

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
