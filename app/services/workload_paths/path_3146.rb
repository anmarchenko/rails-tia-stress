# frozen_string_literal: true

module WorkloadPaths
  class Path3146
    INDEX = 3146
    MODEL_OFFSETS = [67, 58, 24, 64, 179, 143, 46, 72, 145, 1].freeze
    SALT = 21367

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
