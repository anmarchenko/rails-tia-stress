# frozen_string_literal: true

module WorkloadPaths
  class Path3990
    INDEX = 3990
    MODEL_OFFSETS = [116, 80, 73, 137, 100, 189, 121, 38, 153, 187, 74, 159].freeze
    SALT = 66811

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
