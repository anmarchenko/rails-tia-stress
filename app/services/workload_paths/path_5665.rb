# frozen_string_literal: true

module WorkloadPaths
  class Path5665
    INDEX = 5665
    MODEL_OFFSETS = [133, 136, 65, 64, 185, 103, 2, 36, 137, 46].freeze
    SALT = 19985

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
