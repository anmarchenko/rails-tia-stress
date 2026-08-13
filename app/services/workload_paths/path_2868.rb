# frozen_string_literal: true

module WorkloadPaths
  class Path2868
    INDEX = 2868
    MODEL_OFFSETS = [146, 102, 130, 195, 182, 108, 67, 136, 87, 148, 177].freeze
    SALT = 12945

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
