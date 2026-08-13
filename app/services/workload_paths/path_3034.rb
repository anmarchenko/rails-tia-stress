# frozen_string_literal: true

module WorkloadPaths
  class Path3034
    INDEX = 3034
    MODEL_OFFSETS = [33, 26, 25, 11, 165, 13, 175, 64, 181].freeze
    SALT = 84362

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
