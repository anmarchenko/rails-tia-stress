# frozen_string_literal: true

module WorkloadPaths
  class Path0918
    INDEX = 918
    MODEL_OFFSETS = [68, 25, 26, 4, 124, 38, 160, 117, 145, 126, 180].freeze
    SALT = 56962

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
