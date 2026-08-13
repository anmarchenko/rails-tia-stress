# frozen_string_literal: true

module WorkloadPaths
  class Path4199
    INDEX = 4199
    MODEL_OFFSETS = [2, 198, 77, 196, 54, 6, 180].freeze
    SALT = 16700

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
