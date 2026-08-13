# frozen_string_literal: true

module WorkloadPaths
  class Path6218
    INDEX = 6218
    MODEL_OFFSETS = [32, 130, 29, 78, 113, 117, 101, 17, 142, 193, 2, 183].freeze
    SALT = 92658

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
