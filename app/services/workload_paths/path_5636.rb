# frozen_string_literal: true

module WorkloadPaths
  class Path5636
    INDEX = 5636
    MODEL_OFFSETS = [173, 34, 101, 146, 134, 37, 125, 35, 171, 64].freeze
    SALT = 54937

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
