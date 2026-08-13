# frozen_string_literal: true

module WorkloadPaths
  class Path0547
    INDEX = 547
    MODEL_OFFSETS = [146, 37, 178, 128, 118, 32, 114].freeze
    SALT = 80587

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
