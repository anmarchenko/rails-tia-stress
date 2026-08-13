# frozen_string_literal: true

module WorkloadPaths
  class Path5595
    INDEX = 5595
    MODEL_OFFSETS = [137, 179, 86, 104, 138, 194, 56].freeze
    SALT = 84425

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
