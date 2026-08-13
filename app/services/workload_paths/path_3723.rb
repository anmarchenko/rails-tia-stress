# frozen_string_literal: true

module WorkloadPaths
  class Path3723
    INDEX = 3723
    MODEL_OFFSETS = [145, 122, 174, 197, 149, 130, 126, 86].freeze
    SALT = 59642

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
