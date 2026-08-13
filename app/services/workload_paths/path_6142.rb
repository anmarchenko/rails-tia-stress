# frozen_string_literal: true

module WorkloadPaths
  class Path6142
    INDEX = 6142
    MODEL_OFFSETS = [61, 86, 77, 179, 60, 41, 193, 31, 141, 173, 81].freeze
    SALT = 20163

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
