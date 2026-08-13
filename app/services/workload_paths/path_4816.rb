# frozen_string_literal: true

module WorkloadPaths
  class Path4816
    INDEX = 4816
    MODEL_OFFSETS = [92, 144, 151, 32, 108, 27, 15, 53, 11].freeze
    SALT = 69976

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
