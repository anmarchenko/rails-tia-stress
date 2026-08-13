# frozen_string_literal: true

module WorkloadPaths
  class Path6268
    INDEX = 6268
    MODEL_OFFSETS = [88, 7, 41, 67, 59, 16, 149, 79, 13, 121].freeze
    SALT = 10060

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
