# frozen_string_literal: true

module WorkloadPaths
  class Path4414
    INDEX = 4414
    MODEL_OFFSETS = [25, 13, 35, 52].freeze
    SALT = 12529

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
