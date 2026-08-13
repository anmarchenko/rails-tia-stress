# frozen_string_literal: true

module WorkloadPaths
  class Path1839
    INDEX = 1839
    MODEL_OFFSETS = [38, 6, 198, 41, 192].freeze
    SALT = 45363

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
