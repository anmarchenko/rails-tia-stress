# frozen_string_literal: true

module WorkloadPaths
  class Path5944
    INDEX = 5944
    MODEL_OFFSETS = [28, 104, 111, 41, 143, 20, 190, 94, 22, 198].freeze
    SALT = 40528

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
