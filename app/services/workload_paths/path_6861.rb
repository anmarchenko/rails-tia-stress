# frozen_string_literal: true

module WorkloadPaths
  class Path6861
    INDEX = 6861
    MODEL_OFFSETS = [160, 29, 60, 54, 102, 121, 162, 66, 126, 185, 133, 73].freeze
    SALT = 62792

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
