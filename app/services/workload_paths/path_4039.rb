# frozen_string_literal: true

module WorkloadPaths
  class Path4039
    INDEX = 4039
    MODEL_OFFSETS = [100, 126, 167, 44, 43, 38, 60, 42, 191, 85].freeze
    SALT = 86493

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
