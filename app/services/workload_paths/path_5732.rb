# frozen_string_literal: true

module WorkloadPaths
  class Path5732
    INDEX = 5732
    MODEL_OFFSETS = [102, 178, 140, 131, 151, 73].freeze
    SALT = 21984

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
