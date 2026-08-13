# frozen_string_literal: true

module WorkloadPaths
  class Path3710
    INDEX = 3710
    MODEL_OFFSETS = [145, 86, 182, 39, 72, 21, 9, 112, 10, 109].freeze
    SALT = 66802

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
