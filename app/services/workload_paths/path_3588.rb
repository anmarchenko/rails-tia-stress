# frozen_string_literal: true

module WorkloadPaths
  class Path3588
    INDEX = 3588
    MODEL_OFFSETS = [32, 100, 181, 187, 127].freeze
    SALT = 41277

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
