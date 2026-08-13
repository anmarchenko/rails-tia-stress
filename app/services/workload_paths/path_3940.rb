# frozen_string_literal: true

module WorkloadPaths
  class Path3940
    INDEX = 3940
    MODEL_OFFSETS = [139, 181, 174, 145, 115, 135, 175, 184, 136, 151, 166].freeze
    SALT = 36699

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
