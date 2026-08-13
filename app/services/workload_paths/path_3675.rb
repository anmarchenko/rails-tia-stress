# frozen_string_literal: true

module WorkloadPaths
  class Path3675
    INDEX = 3675
    MODEL_OFFSETS = [74, 99, 176, 57, 108, 178, 132, 88, 162].freeze
    SALT = 86651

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
