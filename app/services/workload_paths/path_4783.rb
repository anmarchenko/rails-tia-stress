# frozen_string_literal: true

module WorkloadPaths
  class Path4783
    INDEX = 4783
    MODEL_OFFSETS = [120, 182, 142, 90, 165, 158, 147, 135].freeze
    SALT = 86846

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
