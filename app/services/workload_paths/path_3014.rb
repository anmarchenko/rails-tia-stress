# frozen_string_literal: true

module WorkloadPaths
  class Path3014
    INDEX = 3014
    MODEL_OFFSETS = [27, 146, 137, 69, 13, 148, 119, 5].freeze
    SALT = 43609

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
