# frozen_string_literal: true

module WorkloadPaths
  class Path4508
    INDEX = 4508
    MODEL_OFFSETS = [100, 69, 42, 54, 107, 39, 180].freeze
    SALT = 97336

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
