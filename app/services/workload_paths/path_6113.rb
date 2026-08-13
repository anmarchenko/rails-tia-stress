# frozen_string_literal: true

module WorkloadPaths
  class Path6113
    INDEX = 6113
    MODEL_OFFSETS = [59, 9, 112, 104, 6, 142, 136, 111, 161, 73].freeze
    SALT = 19304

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
