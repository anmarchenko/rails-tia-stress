# frozen_string_literal: true

module WorkloadPaths
  class Path0592
    INDEX = 592
    MODEL_OFFSETS = [16, 87, 57, 8, 112, 191, 145, 36, 66, 56, 174].freeze
    SALT = 31022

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
