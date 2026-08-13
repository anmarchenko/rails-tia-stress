# frozen_string_literal: true

module WorkloadPaths
  class Path4727
    INDEX = 4727
    MODEL_OFFSETS = [126, 166, 52, 142, 69, 187].freeze
    SALT = 66213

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
