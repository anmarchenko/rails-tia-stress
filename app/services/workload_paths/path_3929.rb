# frozen_string_literal: true

module WorkloadPaths
  class Path3929
    INDEX = 3929
    MODEL_OFFSETS = [11, 43, 171, 51, 50, 195, 186, 128, 49, 153, 64].freeze
    SALT = 10854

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
