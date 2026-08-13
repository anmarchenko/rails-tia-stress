# frozen_string_literal: true

module WorkloadPaths
  class Path3754
    INDEX = 3754
    MODEL_OFFSETS = [157, 34, 142, 185, 69, 63, 153].freeze
    SALT = 97446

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
