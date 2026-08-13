# frozen_string_literal: true

module WorkloadPaths
  class Path4870
    INDEX = 4870
    MODEL_OFFSETS = [120, 158, 100, 40, 136, 69, 127].freeze
    SALT = 87069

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
