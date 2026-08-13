# frozen_string_literal: true

module WorkloadPaths
  class Path3509
    INDEX = 3509
    MODEL_OFFSETS = [83, 46, 27, 82, 108, 166, 77, 151, 122, 126, 184, 84].freeze
    SALT = 34066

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
