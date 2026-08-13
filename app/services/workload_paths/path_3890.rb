# frozen_string_literal: true

module WorkloadPaths
  class Path3890
    INDEX = 3890
    MODEL_OFFSETS = [51, 143, 123, 89, 27, 107, 177].freeze
    SALT = 40546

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
