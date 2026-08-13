# frozen_string_literal: true

module WorkloadPaths
  class Path1835
    INDEX = 1835
    MODEL_OFFSETS = [139, 127, 104, 198, 175, 34, 186].freeze
    SALT = 54675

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
