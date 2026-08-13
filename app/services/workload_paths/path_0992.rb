# frozen_string_literal: true

module WorkloadPaths
  class Path0992
    INDEX = 992
    MODEL_OFFSETS = [158, 164, 191, 175, 97, 22, 113, 136, 108, 165].freeze
    SALT = 35690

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
